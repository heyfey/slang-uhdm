module dut #(parameter bit E = 1) (input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  if (E) begin : gb
    wire t [2:0] w;
    assign w = x;
    assign y = w;
  end
endmodule
