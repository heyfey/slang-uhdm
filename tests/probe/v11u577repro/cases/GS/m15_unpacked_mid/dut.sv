// The selected members are unpacked (an unpacked struct with an unpacked array member).
module dut(input logic [7:0] a, output logic [7:0] q);
  typedef struct { logic [1:0][7:0] e; } o_t;
  typedef struct { o_t ops [2]; } l_t;
  if (1) begin : g
    l_t l;
    always_comb begin l.ops[1].e[1] = a; l.ops[1].e[0] = a; l.ops[0].e = '0; end
    assign q = l.ops[1].e[0];
  end
endmodule
