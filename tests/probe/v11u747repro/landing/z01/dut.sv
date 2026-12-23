package p;
  typedef int file_t;
  typedef enum { LOW, MID, HIGH } lvl_e;
  parameter file_t STDOUT = 32'h8000_0001;
  parameter int    WIDTH  = 8;
  localparam int   DEPTH  = 4;
  parameter lvl_e  DEFLVL = MID;
  parameter logic [7:0] MASK = 8'hF0;
  function automatic int pf(int a = WIDTH, file_t f = STDOUT);
    return a;
  endfunction
  virtual class base;
    pure virtual function void summarize(file_t file = STDOUT);
  endclass
  class srv extends base;
    function new(int n = WIDTH, int d = DEPTH);
    endfunction
    virtual function void summarize(file_t file = STDOUT);
    endfunction
    function void set(int w = WIDTH, lvl_e l = DEFLVL, logic [7:0] m = MASK);
    endfunction
    task run(input int n = DEPTH, input file_t f = STDOUT);
    endtask
    static function int twice(int w = WIDTH + 1, int v = WIDTH * DEPTH);
      return w;
    endfunction
    extern function void later(file_t file = STDOUT, int k = WIDTH);
    extern task tlater(int k = DEPTH);
  endclass
  function void srv::later(file_t file = STDOUT, int k = WIDTH);
  endfunction
  task srv::tlater(int k = DEPTH);
  endtask
  class other;
    function void set(int w = WIDTH, int lit = 5, int q = p::WIDTH);
    endfunction
  endclass
endpackage
module top;
  import p::*;
  srv s;
  initial begin
    s = new;
    s.set();
  end
endmodule
