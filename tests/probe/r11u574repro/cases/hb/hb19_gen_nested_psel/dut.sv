typedef struct packed { logic [3:0] W; logic [3:0] V; } cfg_t;
module dut #(parameter cfg_t P = '{W: 4'd5, V: 4'd2}) (input logic [15:0] a, output logic [7:0] o);
  if (P.V == 2) begin : g
    if (P.W == 5) begin : h
      assign o = a[P.W:1];
    end
  end
endmodule
