interface class i;
  pure virtual function int f(int a);
endclass
class c implements i;
  extern virtual function int f(int a);
endclass
