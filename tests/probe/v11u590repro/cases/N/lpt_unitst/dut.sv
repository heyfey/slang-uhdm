typedef struct packed {logic [3:0] a;} S;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  localparam type T = S;
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
