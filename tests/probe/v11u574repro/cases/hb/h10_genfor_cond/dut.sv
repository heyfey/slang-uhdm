typedef struct packed { logic [3:0] W; logic [3:0] V; } cfg_t;
module dut #(parameter cfg_t P = '{W: 4'd5, V: 4'd2}) (input logic [15:0] a, output logic [3:0] o);
  for (genvar k = 0; k < 4; k++) begin : g
    assign o[k] = a[k+P.V -: 1];
  end
endmodule
