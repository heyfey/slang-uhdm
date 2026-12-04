typedef struct packed { logic [3:0] W; } in_t;
typedef struct packed { in_t I; logic [3:0] V; } cfg_t;
module dut #(parameter cfg_t P = '{I: '{W: 4'd5}, V: 4'd2}) (input logic [15:0] a, output logic [4:0] o);
  if (P.V == 2) begin : g
    assign o = a[P.I.W:1];
  end
endmodule
