typedef struct packed { logic [3:0] W; logic [3:0] V; } cfg_t;
module dut #(parameter cfg_t P = '{W: 4'd5, V: 4'd2}) (input logic [15:0] a, output logic o);
  localparam logic [15:0] M = 16'h00F0;
  if (M[P.W:1] != 0) begin : g
    assign o = a[0];
  end
endmodule
