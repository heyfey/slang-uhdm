module mid #(parameter int unsigned AW = 3) (input logic [7:0] i, output logic [7:0] o);
  if (1) begin : g
    localparam int GW = 6;
    typedef logic [GW-1:0] f_t;
    typedef struct packed { logic [$bits(f_t)-1:0] m; } e_t;
    e_t v;
  end
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  mid #(.AW(9)) u (.i(i), .o(o));
endmodule
