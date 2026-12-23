module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    typedef struct packed {logic [3:0] x;} S; typedef struct packed {S [1:0] a;} T;
    T w;
    assign o[k] = i[k];
  end
endmodule
