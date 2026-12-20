module top;
  int r;
  initial begin
    typedef int a_t;
    typedef a_t q_t[$];
    typedef bit [3:0] b_t[2];
    q_t a;
    b_t b;
    a.push_back(1);
    b[0] = 1;
    r = a.size() + b[0];
  end
endmodule
