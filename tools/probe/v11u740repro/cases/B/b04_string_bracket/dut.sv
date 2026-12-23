package p;
  typedef struct packed { logic [7:0] offset; logic [7:0] size; } info_t;
  localparam info_t Info [2] = '{ '{offset: 8'd0, size: 8'd2}, '{offset: 8'd2, size: 8'd2} };
  localparam int Idx [2] = '{0, 1};
  localparam int Jdx [2] = '{1, 0};
endpackage
module sink (input logic [15:0] d, output logic [15:0] q);
  assign q = d;
endmodule
module dut import p::*; (input logic [31:0] data_i, output logic [31:0] data_o);
  localparam string S = "a";
  for (genvar k = 0; k < 2; k++) begin : g
    sink u (.d({8'(S == "]["), data_i[Idx[k]*8 +: 8]}), .q(data_o[k*16 +: 16]));
  end
endmodule
