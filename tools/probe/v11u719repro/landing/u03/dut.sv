package p;
  typedef logic [15:0] data_t;
  typedef bit [7:0] byte_t;
  typedef struct packed { logic [3:0] h; logic [3:0] l; } st_t;
  typedef enum logic [1:0] { E0, E1, E2 } en_t;
endpackage
interface bus (input p::data_t [1:0] di, output p::data_t [1:0] dq);
  assign dq = di;
endinterface
module top import p::*; (
  input  p::data_t [0:0] d1,
  output p::data_t [0:0] y1,
  input  p::data_t [1:0][2:0] d2,
  output p::data_t [1:0][2:0] y2,
  input  p::byte_t [3:0] b1,
  output p::byte_t [3:0] yb,
  input  p::st_t [1:0] s1,
  output p::st_t [1:0] ys,
  input  p::en_t [2:0] e1,
  output p::en_t [2:0] ye,
  input  data_t [1:0] w1,
  output data_t [1:0] yw,
  inout  wire p::data_t [1:0] io1,
  input  p::data_t plain,
  output p::data_t yplain
);
  p::data_t [1:0] local_v;
  function automatic p::data_t [1:0] swap(input p::data_t [1:0] a);
    swap = {a[0], a[1]};
  endfunction
  assign y1 = d1;
  assign y2 = d2;
  assign yb = b1;
  assign ys = s1;
  assign ye = e1;
  assign local_v = swap(w1);
  assign yw = local_v;
  assign yplain = plain ^ io1[0];
  bus bi (.di(w1), .dq());
endmodule
