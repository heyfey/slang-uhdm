module top;
  interface class a_if;
    typedef int a_t;
    typedef logic [3:0] v_t;
    pure virtual function void fa(a_t x);
  endclass
  interface class b_if;
    typedef bit [7:0] b_t;
    pure virtual function void fb(b_t y);
  endclass
  class impl implements a_if, b_if;
    virtual function void fa(a_if::a_t x);
    endfunction
    virtual function void fb(b_if::b_t y);
    endfunction
    function a_if::v_t both(a_if::a_t x, b_if::b_t y, a_if::v_t z);
      return z;
    endfunction
    task t(input a_if::a_t x);
    endtask
  endclass
  impl obj;
  initial begin
    obj = new;
    obj.fa(3);
  end
endmodule
