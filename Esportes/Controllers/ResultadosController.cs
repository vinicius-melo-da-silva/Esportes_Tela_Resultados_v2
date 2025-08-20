using Esportes.Data;
using Esportes.Models;
using Microsoft.AspNetCore.Mvc;
using MySql.Data.MySqlClient;

public class ResultadosController : Controller
{
    private readonly Database db = new Database();

    public IActionResult Index()
    {
        List<ResultadoAtleta> resultados = new List<ResultadoAtleta>();

        using (MySqlConnection conn = db.GetConnection())
        {
            string sql = @"SELECT ra.*, a.nomeAtleta, p.nomeProva, e.ano 
                          FROM resultadosatletas ra
                          JOIN atletas a ON ra.codAtleta = a.codAtleta
                          JOIN provas p ON ra.codProva = p.codProva
                          JOIN edicao e ON ra.edicao = e.codedicao
                          ORDER BY e.ano DESC, a.nomeAtleta";

            MySqlCommand cmd = new MySqlCommand(sql, conn);

            using (var reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    resultados.Add(new ResultadoAtleta
                    {
                        CodAtletaRes = reader.GetInt32("codAtletaRes"),
                        CodAtleta = reader.GetInt32("codAtleta"),
                        CodProva = reader.GetInt32("codProva"),
                        Edicao = reader.GetInt32("edicao"),
                        Resultado = reader.IsDBNull(reader.GetOrdinal("resultado")) ? null : reader.GetString("resultado"),
                        Medalha = reader.IsDBNull(reader.GetOrdinal("medalha")) ? null : reader.GetString("medalha"),
                        NomeAtleta = reader.GetString("nomeAtleta"),
                        NomeProva = reader.GetString("nomeProva"),
                        AnoEdicao = reader.GetInt32("ano").ToString()
                    });
                }
            }
        }

        return View(resultados);
    }

    public IActionResult Criar()
    {
        ViewBag.Atletas = GetAtletas();
        ViewBag.Provas = GetProvas();
        ViewBag.Edicoes = GetEdicoes();
        return View();
    }

    [HttpPost]
    public IActionResult Criar(ResultadoAtleta res)
    {
        using (var conn = db.GetConnection())
        {
            var sql = @"INSERT INTO resultadosatletas (codAtleta, codProva, edicao, resultado, medalha)
                        VALUES (@atleta, @prova, @edicao, @resultado, @medalha)";

            var cmd = new MySqlCommand(sql, conn);
            cmd.Parameters.AddWithValue("@atleta", res.CodAtleta);
            cmd.Parameters.AddWithValue("@prova", res.CodProva);
            cmd.Parameters.AddWithValue("@edicao", res.Edicao);
            cmd.Parameters.AddWithValue("@resultado", res.Resultado);
            cmd.Parameters.AddWithValue("@medalha", res.Medalha);

            cmd.ExecuteNonQuery();
        }

        return RedirectToAction("Index");
    }

    private List<Atletas> GetAtletas()
    {
        List<Atletas> atletas = new List<Atletas>();

        using (var conn = db.GetConnection())
        {
            var sql = "SELECT codAtleta, nomeAtleta FROM atletas ORDER BY nomeAtleta";
            var cmd = new MySqlCommand(sql, conn);
            var reader = cmd.ExecuteReader();
            
                while (reader.Read())
                {
                    atletas.Add(new Atletas
                    {
                        CodAtleta = reader.GetInt32("codAtleta"),
                        NomeAtleta = reader.GetString("nomeAtleta")
                    });
                }
        }

        return atletas;
    }

    private List<Prova> GetProvas()
    {
        List<Prova> provas = new List<Prova>();

        using (var conn = db.GetConnection())
        {
            var sql = @"SELECT p.codProva, p.nomeProva, m.nomeModalidade 
                       FROM provas p
                       JOIN modalidades m ON p.codModalidade = m.codModalidade
                       ORDER BY m.nomeModalidade, p.nomeProva";

            var cmd = new MySqlCommand(sql, conn);

            using (var reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    provas.Add(new Prova
                    {
                        CodProva = reader.GetInt32("codProva"),
                        NomeProva = reader.GetString("nomeProva"),
                        Modalidade = reader.GetString("nomeModalidade")
                    });
                }
            }
        }

        return provas;
    }

    private List<Edicao> GetEdicoes()
    {
        List<Edicao> edicoes = new List<Edicao>();

        using (var conn = db.GetConnection())
        {
            var sql = "SELECT codedicao, ano, sede FROM edicao ORDER BY ano DESC";
            var cmd = new MySqlCommand(sql, conn);

            using (var reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    edicoes.Add(new Edicao
                    {
                        Codedicao = reader.GetInt32("codedicao"),
                        Ano = reader.GetInt32("ano"),
                        Sede = reader.GetString("sede")
                    });
                }
            }
        }

        return edicoes;
    }
}