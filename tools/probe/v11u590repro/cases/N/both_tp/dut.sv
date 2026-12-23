typedef struct packed {logic [3:0] a;} T;
module dut #(parameter bit P = 1'b1, parameter type T = logic [3:0]) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    T w;
    assign o = i;
  end
endmodule
