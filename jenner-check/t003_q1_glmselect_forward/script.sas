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

/*Using forward selection to drop insignificant variables based on p_values - taking significance level to be 15%*/
proc glmselect data = game plots = all;
class genre(split) rating(split) year_of_release(split) platform(split);
model log_global_sales = log_critic_score log_critic_count log_user_score log_user_count genre rating year_of_release platform
/selection=forward(select=sl sle=0.15) stats=all showpvalues;
run;
