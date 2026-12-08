/* Sample orders standing in for the real order tables */
data orders_in;
  length country $10 sls_org $4 product_line_group $12;
  input country $ sls_org $ product_line_group $ order_id;
  datalines;
JAPAN JP03 CUCUMBER 1
Japan JP03 TOMATO 2
JAPAN JP01 CUCUMBER 3
France FR01 CU-HYBRID 4
JAPAN JP03 PEPPER 5
Japan JP03 cu_seeds 6
;
run;

/***********************************************************************/
/*Type: Utility*/
/*Use: Used as a macro*/
/*Purpose: Used to filter out the unwanted orders. */
/*IN: parameter in_table*/

/*OUT:*/
/*	parameter out_table*/
/*	table: orders_filtered_for_checking*/
/***********************************************************************/
%macro filter_orders(in_table=, out_table=);

  data &out_table. orders_filtered_for_checking;
    set &in_table.;
    if 
      (upcase(country)='JAPAN' and sls_org='JP03' and index(upcase(product_line_group), 'CU')>0) 
    then do;
      output orders_filtered_for_checking;
    end; else do;
      output &out_table.;
    end;
  run;

%mend filter_orders;

%filter_orders(in_table=orders_in, out_table=orders_kept);

proc print data=orders_kept; title 'orders_kept'; run;
proc print data=orders_filtered_for_checking; title 'orders_filtered_for_checking'; run;
