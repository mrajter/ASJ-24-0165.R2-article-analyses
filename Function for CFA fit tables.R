# table with fit measures

tbl_fit_measures=function(fit){
  par=fitMeasures(fit)
  q=data.frame(matrix(nrow=5, ncol=2))
  names(q)=c("Parameter", "Value")
  q[1,1]=paste0("\U03c7\U00B2", "/", "df", "/", "p")
  q[2,1]="CFI"
  q[3,1]="TLI"
  q[4,1]="RMSEA[90%CI]"
  q[5,1]="SRMR"
  
  q[1,2]=paste0(format(round(par["chisq"],2), nsmall=2), "/", format(par["df"], nsmall=0), "/", format(round(par["pvalue"], 3), nsmall=3))
  q[2,2]=format(round(par["cfi"],3), nsmall=3)              
  q[3,2]=format(round(par["tli"],3), nsmall=3) 
  q[4,2]=paste0(format(round(par["rmsea"],3), nsmall=3), " [", format(round(par["rmsea.ci.lower"],3), nsmall=3), "-", format(round(par["rmsea.ci.upper"],3),nsmall=3), "]")
  q[5,2]=format(round(par["srmr"],3), nsmall=3) 
  res=flextable::flextable(q)
  res=res %>% flextable::align(align="center", part="all") %>% flextable::autofit()
  return(res)
}



