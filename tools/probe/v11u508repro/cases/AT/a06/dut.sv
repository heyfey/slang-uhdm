package p;
  class C #(parameter int W = 4);
    localparam int B = W + 1;
    typedef enum logic [B-1:0] { e0, e1 } e_t;
    e_t v;
  endclass
endpackage
module top; endmodule
