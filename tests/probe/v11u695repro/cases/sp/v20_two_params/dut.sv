module top (output logic [2:0] o, output logic [2:0] p);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  localparam ctrl_t E = 3'd5;
  ctrl_t m [2];
  ctrl_t n [2];
  always_comb begin
    m = '{default: D};
    n = '{default: E};
  end
  assign o = m[1];
  assign p = n[0];
endmodule
