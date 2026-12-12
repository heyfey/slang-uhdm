module top(input logic clk, input logic [1:0] i, output logic [3:0] o);
  typedef struct packed {logic a; logic b;} e_t;
  always_ff @(posedge clk) begin
    e_t [1:0] v;
    v = i;
    o <= v;
  end
endmodule
