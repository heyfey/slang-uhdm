package pk;
  typedef struct packed { logic [31:0] SIZE; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{SIZE: 32'd22}) (output logic [3:0] o);
  if (1) begin : g
    assign o = P.SIZE[3:0];
  end
endmodule
