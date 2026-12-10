module dut #(parameter bit P = 1'b1, parameter int N = 2) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef struct packed {logic [3:0] x;} S; typedef struct packed {S [N-1:0] a;} T;
    T w;
    assign o = i;
  end
endmodule
