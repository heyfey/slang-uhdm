// references to a type: a function with a typedef return type and
// typedef arguments, declared in ANSI and in non-ANSI form, a call inside
// a parameter's default and inside a range, a task's argument of a struct
// type
package pk;
  typedef logic [7:0] byte_t;
  typedef struct packed { byte_t hi; byte_t lo; } word_t;
  function automatic int width_of(input int n);
    return (n < 2) ? 1 : $clog2(n);
  endfunction
endpackage
module top import pk::*; #(parameter int DEPTH = 12, parameter int AW = width_of(DEPTH))
            (input word_t w, input logic [AW-1:0] addr, output byte_t o, output logic [width_of(DEPTH)-1:0] p);
  function automatic byte_t pick(input word_t v, input logic sel);
    return sel ? v.hi : v.lo;
  endfunction
  function byte_t old_style;
    input byte_t a;
    input [3:0] sh;
    begin
      old_style = a >> sh;
    end
  endfunction
  task automatic put(input word_t v, output byte_t r);
    r = v.lo;
  endtask
  byte_t t;
  always_comb put(w, t);
  assign o = pick(w, addr[0]) ^ old_style(t, 4'd1);
  assign p = addr;
endmodule
