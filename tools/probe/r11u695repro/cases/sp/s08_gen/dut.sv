module top(output logic [8:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  for (genvar i = 0; i < 3; i++) begin : g
    ctrl_t m [2];
    always_comb begin
      m = '{default: D};
    end
    assign o[i*3 +: 3] = m[1];
  end
endmodule
