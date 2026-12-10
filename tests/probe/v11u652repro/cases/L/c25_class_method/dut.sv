module dut (input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  class C;
    beat_t bb [2];
    function void w(input logic [7:0] x, input logic [3:0] y);
      bb[1].data[y*2 +: 8] = x;
    endfunction
  endclass
  assign q = '0;
endmodule
