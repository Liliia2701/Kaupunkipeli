<?php
include "connect.php";

$sql = "SELECT * FROM capitals ORDER BY RAND() LIMIT 5";
$result = $conn->query($sql);

$message = "";
$userAnswers = [];

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $correct = 0;
    $userAnswers = $_POST["answers"] ?? [];

    foreach ($_POST["answers"] as $id => $answer) {
        $id = intval($id);
        $check = $conn->query("SELECT capital FROM capitals WHERE id= $id ")->fetch_assoc();
        if ($answer == $check["capital"]) {
            $correct++;
        }
    }

    $message = "Sait $correct / 5 oikein!";
}
    $result = $conn->query("SELECT * FROM capitals ORDER BY RAND() LIMIT 5");
?>



<!DOCTYPE html>
<html>
<body>
<link rel="stylesheet" href="style.css">
<link rel="icon" type="image/png" href="web.png" />
<nav>
<a href="etusivu.php" class="back-btn"> < Etusivu </a>
</nav>
<fieldset>
    <legend><b>Kaupunkipeli</b></legend>

    <?php if ($message): ?>
        <h3><?php echo htmlspecialchars($message); ?></h3>
    <?php endif; ?>

    <form method="POST">

        <?php while ($row = $result->fetch_assoc()): ?>
            <p>
                Mikä on <b><?php echo htmlspecialchars($row["country"]); ?></b> pääkaupunki?
                <select name="answers[<?php echo $row['id']; ?>]">
                    <?php
                    $cities = $conn->query("SELECT capital FROM capitals ORDER BY RAND()");
                    while ($city = $cities->fetch_assoc()):
                        $selected = '';
                        if (isset($userAnswers[$row['id']]) && $userAnswers[$row['id']] === $city['capital']) {
                            $selected = 'selected';
                        }
                    ?>
                        <option <?php echo $selected; ?>><?php echo htmlspecialchars($city["capital"]); ?></option>
                    <?php endwhile; ?>
                </select>
            </p>
        <?php endwhile; ?>

        <p>
            <button type="submit">Lähetä</button><p><b>
        </p>

    </form>
</fieldset>
    <p>Projektin teki Kpedu opiskelija Liliia Petruk</p>
    <p>© 2025 Kaupunkipeli</p>
</body>
</html>