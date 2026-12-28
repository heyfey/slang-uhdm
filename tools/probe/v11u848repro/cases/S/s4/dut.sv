// v848 grid S: the columns of objects on a line with an escaped identifier
module top(output int o);
  parameter int abc = 3; wire \w = 1'b0;
  assign o = abc + \w ;
endmodule
