package p;
  class c;
    virtual undef_if vif;
    local virtual undef_if lv;
    int n;
    function void run(real x);
      $display("%f", 1.25);
      n = $rtoi(x * 2.0);
    endfunction
  endclass
endpackage
module top;
  import p::*;
  real r;
  time tm;
  initial begin
    r = $sqrt(2.0);
    $display(r, 3.5, 7ns);
    tm = 5ns;
    #1.5 $display($pow(2.0, 0.5));
  end
endmodule
