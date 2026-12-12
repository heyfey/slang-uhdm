package pk;
  localparam int WP = 2;
endpackage
module dut(input logic [1:0] in, output logic [1:0] out);
  typedef enum logic [pk::WP-1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  assign cur = st_t'(in);
  assign out = cur;
endmodule
