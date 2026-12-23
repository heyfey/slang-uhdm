package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module child(input p::t i, output logic [4:0] o);
  assign o = i;
endmodule
module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    p::t r;
    assign r = x;
    child c(.i(r), .o(y));
  end
endmodule
