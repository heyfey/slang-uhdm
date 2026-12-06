typedef struct packed {logic [3:0] a;} T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    localparam type T = logic [3:0];
    T w;
    assign o = i;
  end
endmodule
