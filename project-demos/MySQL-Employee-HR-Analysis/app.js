const employees=[
{id:1001,name:"Aarav Mehta",department:"Engineering",role:"Software Engineer",hire:"2021-03-15",salary:92000,status:"Active"},
{id:1002,name:"Diya Sharma",department:"Human Resources",role:"HR Generalist",hire:"2022-07-04",salary:61000,status:"Active"},
{id:1003,name:"Kabir Verma",department:"Finance",role:"Financial Analyst",hire:"2020-11-18",salary:78000,status:"Active"},
{id:1004,name:"Ananya Rao",department:"Marketing",role:"Marketing Manager",hire:"2019-05-20",salary:88000,status:"Active"},
{id:1005,name:"Ishaan Gupta",department:"Engineering",role:"Data Engineer",hire:"2023-01-09",salary:96000,status:"Active"},
{id:1006,name:"Meera Iyer",department:"Sales",role:"Account Executive",hire:"2022-02-14",salary:67000,status:"Active"},
{id:1007,name:"Rohan Singh",department:"Operations",role:"Operations Analyst",hire:"2021-09-27",salary:64000,status:"Active"},
{id:1008,name:"Sara Khan",department:"Engineering",role:"QA Engineer",hire:"2024-04-08",salary:72000,status:"Active"},
{id:1009,name:"Arjun Nair",department:"Finance",role:"Accountant",hire:"2023-06-12",salary:59000,status:"Active"},
{id:1010,name:"Aisha Patel",department:"Human Resources",role:"Talent Partner",hire:"2020-08-03",salary:69000,status:"Active"},
{id:1011,name:"Vihaan Das",department:"Sales",role:"Sales Lead",hire:"2018-10-22",salary:91000,status:"Active"},
{id:1012,name:"Myra Joshi",department:"Marketing",role:"Content Strategist",hire:"2023-02-06",salary:57000,status:"Active"},
{id:1013,name:"Aditya Rao",department:"Operations",role:"Logistics Coordinator",hire:"2022-12-01",salary:52000,status:"On Leave"},
{id:1014,name:"Tara Menon",department:"Engineering",role:"Product Designer",hire:"2021-06-17",salary:84000,status:"Active"},
{id:1015,name:"Reyansh Kapoor",department:"Finance",role:"Finance Manager",hire:"2017-04-11",salary:112000,status:"Active"},
{id:1016,name:"Nisha Bhat",department:"Sales",role:"Sales Associate",hire:"2024-01-15",salary:48000,status:"Active"},
{id:1017,name:"Dev Malhotra",department:"Operations",role:"Operations Manager",hire:"2019-12-09",salary:89000,status:"Active"},
{id:1018,name:"Ira Chawla",department:"Marketing",role:"SEO Specialist",hire:"2022-05-30",salary:62000,status:"Exited"},
{id:1019,name:"Yash Kulkarni",department:"Engineering",role:"Backend Developer",hire:"2020-02-24",salary:105000,status:"Active"},
{id:1020,name:"Sana Ali",department:"Human Resources",role:"HR Manager",hire:"2018-09-10",salary:98000,status:"Active"},
{id:1021,name:"Neil Thomas",department:"Sales",role:"Business Development Rep",hire:"2023-10-02",salary:54000,status:"On Leave"},
{id:1022,name:"Pihu Sethi",department:"Operations",role:"Process Analyst",hire:"2024-06-03",salary:56000,status:"Active"}
];
const money=n=>new Intl.NumberFormat("en-IN",{style:"currency",currency:"INR",maximumFractionDigits:0}).format(n);
const departments=[...new Set(employees.map(e=>e.department))];
const active=employees.filter(e=>e.status==="Active");
const avg=Math.round(active.reduce((s,e)=>s+e.salary,0)/active.length);
document.getElementById("kpis").innerHTML=[["22","Sample employees"],[departments.length,"Departments"],[active.length,"Active employees"],[money(avg),"Average active salary"]].map(([v,l])=>'<article class="kpi"><strong>'+v+'</strong><small>'+l+'</small></article>').join("");
const count=departments.map(d=>[d,employees.filter(e=>e.department===d).length]);
const avgs=departments.map(d=>[d,Math.round(active.filter(e=>e.department===d).reduce((s,e)=>s+e.salary,0)/(active.filter(e=>e.department===d).length||1))]);
function bars(target,data,formatter=x=>x,max=Math.max(...data.map(x=>x[1]))){document.getElementById(target).innerHTML=data.map(([label,value])=>'<div class="bar-row"><span>'+label+'</span><div class="track"><div class="fill" style="width:'+Math.max(4,value/max*100)+'%"></div></div><b>'+formatter(value)+'</b></div>').join("")}
bars("deptChart",count,x=>x);bars("salaryChart",avgs,x=>Math.round(x/1000)+"k");
const statuses=["Active","On Leave","Exited"].map(s=>[s,employees.filter(e=>e.status===s).length]);
document.getElementById("statusChart").innerHTML=statuses.map(([s,n])=>'<div class="status-row"><span>'+s+'</span><b>'+n+' · '+Math.round(n/employees.length*100)+'%</b></div>').join("");
const dept=document.getElementById("department");departments.forEach(d=>{const o=document.createElement("option");o.value=d;o.textContent=d;dept.appendChild(o)});
function render(){const q=document.getElementById("search").value.toLowerCase(),d=dept.value;const rows=employees.filter(e=>(!d||e.department===d)&&[e.name,e.role,e.department].join(" ").toLowerCase().includes(q));document.getElementById("employees").innerHTML=rows.map(e=>'<tr><td><span class="person">'+e.name+'</span><span class="sub">ID '+e.id+'</span></td><td>'+e.department+'</td><td>'+e.role+'</td><td>'+e.hire+'</td><td>'+money(e.salary)+'</td><td><span class="pill '+(e.status==="On Leave"?"leave":e.status==="Exited"?"exited":"")+'">'+e.status+'</span></td></tr>').join("");document.getElementById("recordCount").textContent="Showing "+rows.length+" of "+employees.length+" synthetic sample records."}
document.getElementById("search").addEventListener("input",render);dept.addEventListener("change",render);render();