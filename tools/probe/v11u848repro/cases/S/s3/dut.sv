// v848 grid S: the columns of objects on a line with an escaped identifier
module top(output int o);
  parameter int \abcdefgh = 3;
  assign o = \abcdefgh ;
endmodule
