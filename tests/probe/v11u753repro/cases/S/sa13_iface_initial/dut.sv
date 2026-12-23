interface ifc;
  int r;
  initial begin
    typedef int q_t[$];
    q_t q;
    q.push_back(1);
    r = q.size();
  end
endinterface
module top;
  ifc i();
endmodule
