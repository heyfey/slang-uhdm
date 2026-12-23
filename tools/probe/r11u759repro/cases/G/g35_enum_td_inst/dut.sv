package p;
  class c;
    typedef enum bit [1:0] {A=2'b00, B=2'b01} m_e;
    localparam m_e D = B;
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
