program pg(output real o);
  parameter real p = 1.0/0.0;
  initial o = p;
endprogram
module top(output real o);
  pg u(.o(o));
endmodule
