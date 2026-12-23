package p;
  typedef bit [3:0] nib_t;
  class comp;
    typedef bit [1:0] mode_t;
    typedef logic [7:0] byte_t;
    typedef enum bit [1:0] { M_OFF = 0, M_ON = 1, M_AUTO = 2 } sel_e;
    localparam mode_t MODE_DEFAULT = 2'd1;
    localparam byte_t FILL = 8'hA5;
    localparam nib_t NIB = 4'h3;
    parameter mode_t MODE_ALT = MODE_DEFAULT;
    mode_t mode;
    byte_t data;
    function new();
      mode_t m;
      byte_t d;
      m = MODE_DEFAULT;
      d = FILL;
      mode = m;
      data = d;
    endfunction
    function mode_t get_mode(mode_t dflt);
      mode_t r;
      r = (mode == MODE_ALT) ? dflt : mode;
      return r;
    endfunction
    function byte_t mix(byte_t a, nib_t n);
      byte_t t;
      t = a ^ {n, n};
      return t;
    endfunction
    extern function mode_t next_mode(mode_t cur);
    extern task set_data(byte_t v);
  endclass
  function comp::mode_t comp::next_mode(mode_t cur);
    mode_t n;
    n = cur + 2'd1;
    return n;
  endfunction
  task comp::set_data(byte_t v);
    byte_t keep;
    keep = data;
    data = v ^ keep;
  endtask
endpackage
module top;
  import p::*;
  comp c;
  initial begin
    c = new;
    c.set_data(8'h0f);
    $display("%0d %0d %0h", c.get_mode(2'd2), c.next_mode(2'd1), c.mix(8'h11, 4'h2));
  end
endmodule
