module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  if (P) begin : g
    typedef struct packed {logic [3:0] x;} S0; typedef S0 S; typedef struct packed {S a;} T;
    T w;
    assign o = i;
  end
endmodule
