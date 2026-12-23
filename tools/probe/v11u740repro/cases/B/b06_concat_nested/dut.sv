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
  for (genvar k = 0; k < 2; k++) begin : g
    sink u (.d({data_i[Info[k].offset], data_i[Info[Idx[k]].size*2 +: 15]}), .q(data_o[k*16 +: 16]));
  end
endmodule
