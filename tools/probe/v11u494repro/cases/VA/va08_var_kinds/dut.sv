interface ifc; logic s; endinterface
module dut(input int a, output int y);
  typedef union packed { logic [7:0] b; logic [7:0] c; } u_t;
  typedef enum { A0, A1 } en_t;
  ifc i0();
  task automatic tk(input int x, output int o);
    string st;
    real r;
    event ev;
    chandle ch;
    time tm;
    byte by;
    shortint si;
    longint li;
    shortreal sr;
    realtime rt;
    u_t un;
    en_t en;
    virtual ifc vi;
    begin
      string st2;
      real r2;
      event ev2;
      time tm2;
      u_t un2;
      en_t en2;
      virtual ifc vi2;
      st2 = "x";
      r2 = x;
      tm2 = x;
      un2 = x;
      en2 = A1;
      vi2 = i0;
    end
    st = "y";
    r = x;
    tm = x;
    by = x;
    si = x;
    li = x;
    sr = x;
    rt = x;
    un = x;
    en = A0;
    vi = i0;
    o = by;
  endtask
  int z;
  initial tk(a, z);
  assign y = z;
endmodule
