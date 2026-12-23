package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut #(parameter bit E = 1) (input logic [4:0] x, output logic [4:0] y);
  if (E) begin : gb
    p::t r;
    assign r = x;
    if (E) begin : gi
      assign y = r;
    end
  end
endmodule
