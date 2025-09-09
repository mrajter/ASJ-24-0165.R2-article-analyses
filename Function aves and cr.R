aves_cr=function(fit) {
  ##summary(sem_fit1, fit.measures=TRUE, standardized=T, rsquare=T)
  aves=data.frame(semTools::AVE(fit))
  aves=cbind(row.names(aves), aves, semTools::compRelSEM(fit)) #average and composite variability
  names(aves)=c("Variable", "AVE", "CR")
  a=flextable::flextable(aves) %>% flextable::set_caption(caption="AVE's and CR's") 
  return(a)
}