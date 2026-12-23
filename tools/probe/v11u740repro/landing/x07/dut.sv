package p;
  typedef struct packed { logic [7:0] offset; logic [7:0] size; } info_t;
  localparam info_t Info [2] = '{ '{offset: 8'd0, size: 8'd2}, '{offset: 8'd2, size: 8'd2} };
  localparam int Idx [2] = '{0, 1};
endpackage
module sink (input logic [15:0] d, output logic [15:0] q);
  assign q = d;
endmodule
module dut import p::*; (input logic [31:0] data_i, input logic [3:0][7:0] arr, output logic [31:0] data_o, output logic [15:0] r);
  for (genvar k = 0; k < 2; k++) begin : g
    sink u (.d(data_i[Info[k].offset*8 +: 16]), .q(data_o[Info[Idx[k]].offset*8 +: 16]));
  end
  for (genvar m = 0; m < 1; m++) begin : h
    sink v (.d({arr[Idx[m]], arr[Idx[m+1]]}), .q(r));
  end
endmodule
