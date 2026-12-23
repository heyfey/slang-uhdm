module top(output logic [2:0] o);
  localparam struct packed { logic a; logic [1:0] b; } D = '0;
  logic [2:0] m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
