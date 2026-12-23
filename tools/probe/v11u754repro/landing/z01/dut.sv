package w_pkg;
  typedef enum logic [1:0] { KA, KB, KC } kind_e;
  typedef struct packed { kind_e k; logic [5:0] id; } hdr_t;
  function automatic int lg2(bit [31:0] n);
    int result;
    result = 0;
    for (int i = 31; i >= 0; --i) begin
      if (n[i]) begin
        result = i;
        break;
      end
    end
    return result;
  endfunction
  function automatic int size_width(int max_bytes);
    if (max_bytes >= 2) begin
      return lg2(max_bytes - 1) + 1;
    end
    else begin
      return 1;
    end
  endfunction
  function automatic int hdr_width(int max_bytes);
    int width;
    width  = 0;
    width += $bits(kind_e);
    width += $bits(hdr_t);
    width += size_width(max_bytes);
    return width;
  endfunction
  function automatic int end_width(int data_width);
    return (data_width >= 16) ? lg2((data_width / 8) - 1) + 1 : 1;
  endfunction
  function automatic int flit_width(int data_width, int max_bytes);
    int a;
    int b;
    a = hdr_width(max_bytes);
    b = end_width(data_width) + data_width;
    return (a > b) ? a : b;
  endfunction
endpackage
module top import w_pkg::*; #(parameter int DW = 64, parameter int MB = 32) (
  input  logic [flit_width(DW, MB)-1:0] i,
  output logic [flit_width(DW, MB)-1:0] o
);
  localparam int SW = size_width(MB);
  localparam int HW = hdr_width(MB);
  localparam int EW = end_width(DW);
  logic [SW-1:0] s;
  logic [HW-1:0] h;
  logic [EW-1:0] e;
  assign s = i[SW-1:0];
  assign h = i[HW-1:0];
  assign e = i[EW-1:0];
  assign o = i;
endmodule
