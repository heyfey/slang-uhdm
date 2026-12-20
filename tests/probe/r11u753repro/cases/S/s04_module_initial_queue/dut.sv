module top ();
  initial begin
    typedef int iq_t[$];
    iq_t x;
    x.push_back(1);
  end
endmodule
