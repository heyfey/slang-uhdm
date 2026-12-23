module top(input logic [7:0] pf, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
  typedef bit [1:0][3:0] bt;
  for (genvar x = 0; x < 1; x++) begin : g
    t a [2];
    var t b [2];
    wire t w [2];
    t s;
    t q [$];
    bt c [2];
    t d [2] = '{default: '0};
    t e [2], f [3];
    localparam t LP = 8'h5a;
    assign w[0] = pf;
    assign s = pf;
    always_comb begin
      t loc [2];
      loc[0] = pf;
      b[0] = loc[0];
    end
  end
  t m [2];
  assign o = g[0].s ^ g[0].w[0] ^ g[0].LP;
endmodule
