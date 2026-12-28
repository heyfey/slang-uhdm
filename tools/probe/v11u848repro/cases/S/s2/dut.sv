// v848 grid S: the columns of objects on a line with an escaped identifier
module top(output int o);
  parameter int \abc = 3, \de = 4;
  assign o = \abc + \de ;
endmodule
