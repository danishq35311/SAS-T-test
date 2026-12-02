/*
Question 1
*/
data game;
set work.videogames;
log_global_sales = log(global_sales);
log_critic_count = log(critic_count);
log_user_count = log(user_count);
log_critic_score = log(critic_score);
log_user_score = log(user_score);

proc glmmod data = game outdesign = work.main_with_indicators noprint;
class genre rating year_of_release platform;
model global_sales = critic_score critic_count user_score user_count genre rating year_of_release platform log_critic_count log_user_count log_critic_score log_user_score log_global_sales / noint;
run;

proc reg  data = work.main_with_indicators;
model col47 = col6 col8-col10 col12-col19 col23-col27 col30 col32-col34 col36-col37 col40-col41 col43-col46;
title 'Global Sales ~ Reviews';
run;

proc reg data = work.main_with_indicators;
model  col47 = col6 col8-col10 col12-col19 col23-col27 col30 col32-col34 col36-col37 col40-col41 col43-col46 / vif collinoint;
output out = work.regdata2 cookd = cookd student = sresiduals;
run;
proc contents data=work.regdata2;
run;

