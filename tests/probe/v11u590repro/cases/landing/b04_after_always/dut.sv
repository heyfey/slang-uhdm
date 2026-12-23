typedef struct packed {logic [3:0] a;} T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    logic [3:0] r;
    always_comb r = i;
    T w;
    assign o = r;
  end
endmodule
