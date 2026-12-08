
module top(output real o);
  parameter int unsigned p = unsigned'(10/0);
  assign o = p;
endmodule
