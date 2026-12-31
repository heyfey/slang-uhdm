module a(input x);
endmodule
module a2(input y);
endmodule
package pk;
  parameter int K = 4;
endpackage
module top;
  logic [pk::K:0] v;
  a i(.x(1'b0));
endmodule
