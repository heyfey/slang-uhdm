package p;
  typedef enum logic [1:0] { Unbuffered, Buffered } part_variant_e;
  typedef struct packed { part_variant_e variant; logic [11:0] offset; logic [11:0] size; } part_info_t;
  parameter part_info_t PartInfoDefault = '{variant: Unbuffered, offset: 12'd0, size: 12'd1};
  parameter int NumPart = 3;
  parameter part_info_t [NumPart-1:0] PartInfo = '{
    '{variant: Buffered,   offset: 12'd6, size: 12'd2},
    '{variant: Buffered,   offset: 12'd2, size: 12'd4},
    '{variant: Unbuffered, offset: 12'd0, size: 12'd2}
  };
endpackage
module c import p::*; #(parameter part_info_t Info = PartInfoDefault, parameter logic [Info.size*8-1:0] DataDefault = '0) (input logic [Info.size*8-1:0] data_i, output logic [Info.size*8-1:0] data_o);
  assign data_o = data_i ^ DataDefault;
endmodule
module dut import p::*; (input logic [31:0] i, output logic [31:0] o);
  c #(.Info(PartInfo[1])) u (.data_i(i), .data_o(o));
endmodule
