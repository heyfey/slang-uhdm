package p;
  interface class shape_if;
    typedef int unit_t;
    typedef logic [7:0] byte_t;
    pure virtual function void move(unit_t dx, unit_t dy);
    pure virtual function void paint(byte_t color, int alpha, byte_t mask);
    pure virtual task wait_for(unit_t ticks);
    pure virtual function int area(input unit_t scale, output byte_t ok);
  endclass
  interface class solid_if extends shape_if;
    typedef bit [3:0] nib_t;
    pure virtual function void carve(unit_t depth, nib_t tool, byte_t mask);
  endclass
  virtual class base;
    typedef int count_t;
    pure virtual function void step(count_t n, count_t m);
    virtual function void run(count_t n);
    endfunction
  endclass
endpackage
module top;
  import p::*;
  interface class local_if;
    typedef int id_t;
    pure virtual function void tag(id_t id, id_t other);
  endclass
endmodule
