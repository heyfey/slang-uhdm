package pk;
  typedef struct packed { logic [3:0] W; logic [3:0] V; } cfg_t;
  localparam cfg_t C = '{W: 4'd5, V: 4'd2};
endpackage
module dut (input logic [15:0] a, output logic [4:0] o);
  if (pk::C.V == 2) begin : g
    assign o = a[pk::C.W:1];
  end
endmodule
