package pk;
  typedef bit [7:0] b8_t;
endpackage
interface bus_if;
  pk::b8_t d;
endinterface
package pc;
  import pk::*;
  class drv_c;
    virtual bus_if vif;
    b8_t x;
    b8_t y;
    task run();
      x = vif.d;
      y = x;
    endtask
  endclass
endpackage
module top;
  bus_if u();
endmodule
