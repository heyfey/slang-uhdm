interface top;
class C;
  typedef struct packed {logic a; logic b;} T;
endclass
class U;
  C::T x;
endclass
endinterface
